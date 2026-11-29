import SceneKit
import UIKit

/// Soft HT SoftFaceShieldWeldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceShieldWeldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJFBlooms(on: root)
        addEJFStems(on: root)
        addEJFLeaves(on: root)
        addEJFBees(on: root)
        addEJFDew(on: root)
        addEJFGrass(on: root)
        addEJFButterfly(on: root)
        addEJFStone(on: root)
        addEJFSoil(on: root)
        addEJFCloth(on: root)
        addEJFBase(on: root)
        addEJFShadow(on: root)
        polishSoftFaceShieldWeldMossCrestMaterials(on: root)
    }

    private static func addEJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceShieldWeldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJFStems(on root: SCNNode) {
        if root.childNode(withName: "htEJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceShieldWeldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceShieldWeldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJFBees(on root: SCNNode) {
        if root.childNode(withName: "htEJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceShieldWeldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJFDew(on root: SCNNode) {
        if root.childNode(withName: "htEJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceShieldWeldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceShieldWeldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceShieldWeldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJFStone(on root: SCNNode) {
        if root.childNode(withName: "htEJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceShieldWeldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceShieldWeldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceShieldWeldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJFBase(on root: SCNNode) {
        if root.childNode(withName: "htEJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceShieldWeldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFaceShieldWeldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceShieldWeldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
