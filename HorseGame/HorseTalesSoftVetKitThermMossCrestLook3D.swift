import SceneKit
import UIKit

/// Soft HT SoftVetKitThermMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitThermMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLHBlooms(on: root)
        addHLHStems(on: root)
        addHLHLeaves(on: root)
        addHLHBees(on: root)
        addHLHDew(on: root)
        addHLHGrass(on: root)
        addHLHButterfly(on: root)
        addHLHStone(on: root)
        addHLHSoil(on: root)
        addHLHCloth(on: root)
        addHLHBase(on: root)
        addHLHShadow(on: root)
        polishSoftVetKitThermMossCrestMaterials(on: root)
    }

    private static func addHLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitThermMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLHStems(on root: SCNNode) {
        if root.childNode(withName: "htHLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitThermMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitThermMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLHBees(on root: SCNNode) {
        if root.childNode(withName: "htHLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitThermMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLHDew(on root: SCNNode) {
        if root.childNode(withName: "htHLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitThermMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitThermMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitThermMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLHStone(on root: SCNNode) {
        if root.childNode(withName: "htHLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitThermMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitThermMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitThermMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLHBase(on root: SCNNode) {
        if root.childNode(withName: "htHLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitThermMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitThermMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitThermMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
