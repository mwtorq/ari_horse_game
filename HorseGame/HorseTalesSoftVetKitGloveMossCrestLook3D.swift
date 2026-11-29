import SceneKit
import UIKit

/// Soft HT SoftVetKitGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLRBlooms(on: root)
        addHLRStems(on: root)
        addHLRLeaves(on: root)
        addHLRBees(on: root)
        addHLRDew(on: root)
        addHLRGrass(on: root)
        addHLRButterfly(on: root)
        addHLRStone(on: root)
        addHLRSoil(on: root)
        addHLRCloth(on: root)
        addHLRBase(on: root)
        addHLRShadow(on: root)
        polishSoftVetKitGloveMossCrestMaterials(on: root)
    }

    private static func addHLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLRStems(on root: SCNNode) {
        if root.childNode(withName: "htHLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLRBees(on root: SCNNode) {
        if root.childNode(withName: "htHLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLRDew(on root: SCNNode) {
        if root.childNode(withName: "htHLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLRStone(on root: SCNNode) {
        if root.childNode(withName: "htHLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLRBase(on root: SCNNode) {
        if root.childNode(withName: "htHLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softVetKitGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
