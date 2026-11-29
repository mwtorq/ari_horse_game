import SceneKit
import UIKit

/// Soft HT SoftShirtBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKZBlooms(on: root)
        addIKZStems(on: root)
        addIKZLeaves(on: root)
        addIKZBees(on: root)
        addIKZDew(on: root)
        addIKZGrass(on: root)
        addIKZButterfly(on: root)
        addIKZStone(on: root)
        addIKZSoil(on: root)
        addIKZCloth(on: root)
        addIKZBase(on: root)
        addIKZShadow(on: root)
        polishSoftShirtBlueBarnMossCrestMaterials(on: root)
    }

    private static func addIKZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKZStems(on root: SCNNode) {
        if root.childNode(withName: "htIKZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKZBees(on root: SCNNode) {
        if root.childNode(withName: "htIKZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKZDew(on root: SCNNode) {
        if root.childNode(withName: "htIKZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKZStone(on root: SCNNode) {
        if root.childNode(withName: "htIKZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKZBase(on root: SCNNode) {
        if root.childNode(withName: "htIKZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
