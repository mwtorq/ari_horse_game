import SceneKit
import UIKit

/// Soft HT SoftMachinistJackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMachinistJackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGQBlooms(on: root)
        addEGQStems(on: root)
        addEGQLeaves(on: root)
        addEGQBees(on: root)
        addEGQDew(on: root)
        addEGQGrass(on: root)
        addEGQButterfly(on: root)
        addEGQStone(on: root)
        addEGQSoil(on: root)
        addEGQCloth(on: root)
        addEGQBase(on: root)
        addEGQShadow(on: root)
        polishSoftMachinistJackMossCrestMaterials(on: root)
    }

    private static func addEGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMachinistJackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGQStems(on root: SCNNode) {
        if root.childNode(withName: "htEGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMachinistJackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMachinistJackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGQBees(on root: SCNNode) {
        if root.childNode(withName: "htEGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMachinistJackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGQDew(on root: SCNNode) {
        if root.childNode(withName: "htEGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMachinistJackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMachinistJackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMachinistJackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGQStone(on root: SCNNode) {
        if root.childNode(withName: "htEGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMachinistJackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachinistJackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachinistJackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGQBase(on root: SCNNode) {
        if root.childNode(withName: "htEGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachinistJackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMachinistJackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMachinistJackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
