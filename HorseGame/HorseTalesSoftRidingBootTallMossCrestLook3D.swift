import SceneKit
import UIKit

/// Soft HT SoftRidingBootTallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidingBootTallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKOBlooms(on: root)
        addFKOStems(on: root)
        addFKOLeaves(on: root)
        addFKOBees(on: root)
        addFKODew(on: root)
        addFKOGrass(on: root)
        addFKOButterfly(on: root)
        addFKOStone(on: root)
        addFKOSoil(on: root)
        addFKOCloth(on: root)
        addFKOBase(on: root)
        addFKOShadow(on: root)
        polishSoftRidingBootTallMossCrestMaterials(on: root)
    }

    private static func addFKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidingBootTallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKOStems(on root: SCNNode) {
        if root.childNode(withName: "htFKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidingBootTallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidingBootTallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKOBees(on root: SCNNode) {
        if root.childNode(withName: "htFKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidingBootTallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKODew(on root: SCNNode) {
        if root.childNode(withName: "htFKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidingBootTallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidingBootTallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidingBootTallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKOStone(on root: SCNNode) {
        if root.childNode(withName: "htFKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidingBootTallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRidingBootTallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRidingBootTallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKOBase(on root: SCNNode) {
        if root.childNode(withName: "htFKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRidingBootTallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRidingBootTallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidingBootTallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
