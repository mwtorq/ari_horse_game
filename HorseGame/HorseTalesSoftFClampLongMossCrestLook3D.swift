import SceneKit
import UIKit

/// Soft HT SoftFClampLongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFClampLongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHFBlooms(on: root)
        addEHFStems(on: root)
        addEHFLeaves(on: root)
        addEHFBees(on: root)
        addEHFDew(on: root)
        addEHFGrass(on: root)
        addEHFButterfly(on: root)
        addEHFStone(on: root)
        addEHFSoil(on: root)
        addEHFCloth(on: root)
        addEHFBase(on: root)
        addEHFShadow(on: root)
        polishSoftFClampLongMossCrestMaterials(on: root)
    }

    private static func addEHFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFClampLongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHFStems(on root: SCNNode) {
        if root.childNode(withName: "htEHFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFClampLongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFClampLongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHFBees(on root: SCNNode) {
        if root.childNode(withName: "htEHFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFClampLongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHFDew(on root: SCNNode) {
        if root.childNode(withName: "htEHFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFClampLongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFClampLongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFClampLongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHFStone(on root: SCNNode) {
        if root.childNode(withName: "htEHFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFClampLongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFClampLongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFClampLongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHFBase(on root: SCNNode) {
        if root.childNode(withName: "htEHFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFClampLongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFClampLongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFClampLongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
