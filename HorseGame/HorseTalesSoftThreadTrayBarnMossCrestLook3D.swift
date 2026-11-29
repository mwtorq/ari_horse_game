import SceneKit
import UIKit

/// Soft HT SoftThreadTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZRBlooms(on: root)
        addJZRStems(on: root)
        addJZRLeaves(on: root)
        addJZRBees(on: root)
        addJZRDew(on: root)
        addJZRGrass(on: root)
        addJZRButterfly(on: root)
        addJZRStone(on: root)
        addJZRSoil(on: root)
        addJZRCloth(on: root)
        addJZRBase(on: root)
        addJZRShadow(on: root)
        polishSoftThreadTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZRStems(on root: SCNNode) {
        if root.childNode(withName: "htJZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZRBees(on root: SCNNode) {
        if root.childNode(withName: "htJZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZRDew(on root: SCNNode) {
        if root.childNode(withName: "htJZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZRStone(on root: SCNNode) {
        if root.childNode(withName: "htJZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZRBase(on root: SCNNode) {
        if root.childNode(withName: "htJZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
