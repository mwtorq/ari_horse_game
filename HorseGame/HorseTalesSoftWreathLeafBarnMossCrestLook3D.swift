import SceneKit
import UIKit

/// Soft HT SoftWreathLeafBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathLeafBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFRBlooms(on: root)
        addJFRStems(on: root)
        addJFRLeaves(on: root)
        addJFRBees(on: root)
        addJFRDew(on: root)
        addJFRGrass(on: root)
        addJFRButterfly(on: root)
        addJFRStone(on: root)
        addJFRSoil(on: root)
        addJFRCloth(on: root)
        addJFRBase(on: root)
        addJFRShadow(on: root)
        polishSoftWreathLeafBarnMossCrestMaterials(on: root)
    }

    private static func addJFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathLeafBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFRStems(on root: SCNNode) {
        if root.childNode(withName: "htJFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathLeafBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathLeafBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFRBees(on root: SCNNode) {
        if root.childNode(withName: "htJFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathLeafBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFRDew(on root: SCNNode) {
        if root.childNode(withName: "htJFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathLeafBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathLeafBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathLeafBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFRStone(on root: SCNNode) {
        if root.childNode(withName: "htJFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathLeafBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathLeafBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathLeafBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFRBase(on root: SCNNode) {
        if root.childNode(withName: "htJFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathLeafBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWreathLeafBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathLeafBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
