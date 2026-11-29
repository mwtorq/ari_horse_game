import SceneKit
import UIKit

/// Soft HT SoftShoeBufferMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeBufferMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZBBlooms(on: root)
        addEZBStems(on: root)
        addEZBLeaves(on: root)
        addEZBBees(on: root)
        addEZBDew(on: root)
        addEZBGrass(on: root)
        addEZBButterfly(on: root)
        addEZBStone(on: root)
        addEZBSoil(on: root)
        addEZBCloth(on: root)
        addEZBBase(on: root)
        addEZBShadow(on: root)
        polishSoftShoeBufferMossCrestMaterials(on: root)
    }

    private static func addEZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeBufferMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZBStems(on root: SCNNode) {
        if root.childNode(withName: "htEZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeBufferMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeBufferMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZBBees(on root: SCNNode) {
        if root.childNode(withName: "htEZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeBufferMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZBDew(on root: SCNNode) {
        if root.childNode(withName: "htEZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeBufferMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeBufferMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeBufferMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZBStone(on root: SCNNode) {
        if root.childNode(withName: "htEZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeBufferMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShoeBufferMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShoeBufferMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZBBase(on root: SCNNode) {
        if root.childNode(withName: "htEZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShoeBufferMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softShoeBufferMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeBufferMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
