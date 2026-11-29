import SceneKit
import UIKit

/// Soft HT SoftSparkLighterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparkLighterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXFBlooms(on: root)
        addEXFStems(on: root)
        addEXFLeaves(on: root)
        addEXFBees(on: root)
        addEXFDew(on: root)
        addEXFGrass(on: root)
        addEXFButterfly(on: root)
        addEXFStone(on: root)
        addEXFSoil(on: root)
        addEXFCloth(on: root)
        addEXFBase(on: root)
        addEXFShadow(on: root)
        polishSoftSparkLighterMossCrestMaterials(on: root)
    }

    private static func addEXFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparkLighterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXFStems(on root: SCNNode) {
        if root.childNode(withName: "htEXFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparkLighterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparkLighterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXFBees(on root: SCNNode) {
        if root.childNode(withName: "htEXFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparkLighterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXFDew(on root: SCNNode) {
        if root.childNode(withName: "htEXFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparkLighterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparkLighterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparkLighterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXFStone(on root: SCNNode) {
        if root.childNode(withName: "htEXFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparkLighterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkLighterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkLighterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXFBase(on root: SCNNode) {
        if root.childNode(withName: "htEXFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkLighterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSparkLighterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparkLighterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
