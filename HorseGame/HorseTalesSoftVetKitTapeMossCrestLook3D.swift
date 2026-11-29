import SceneKit
import UIKit

/// Soft HT SoftVetKitTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLOBlooms(on: root)
        addHLOStems(on: root)
        addHLOLeaves(on: root)
        addHLOBees(on: root)
        addHLODew(on: root)
        addHLOGrass(on: root)
        addHLOButterfly(on: root)
        addHLOStone(on: root)
        addHLOSoil(on: root)
        addHLOCloth(on: root)
        addHLOBase(on: root)
        addHLOShadow(on: root)
        polishSoftVetKitTapeMossCrestMaterials(on: root)
    }

    private static func addHLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLOStems(on root: SCNNode) {
        if root.childNode(withName: "htHLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLOBees(on root: SCNNode) {
        if root.childNode(withName: "htHLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLODew(on root: SCNNode) {
        if root.childNode(withName: "htHLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLOStone(on root: SCNNode) {
        if root.childNode(withName: "htHLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLOBase(on root: SCNNode) {
        if root.childNode(withName: "htHLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
