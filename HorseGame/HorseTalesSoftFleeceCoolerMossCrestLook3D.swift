import SceneKit
import UIKit

/// Soft HT SoftFleeceCoolerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleeceCoolerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTRBlooms(on: root)
        addBTRStems(on: root)
        addBTRLeaves(on: root)
        addBTRBees(on: root)
        addBTRDew(on: root)
        addBTRGrass(on: root)
        addBTRButterfly(on: root)
        addBTRStone(on: root)
        addBTRSoil(on: root)
        addBTRCloth(on: root)
        addBTRBase(on: root)
        addBTRShadow(on: root)
        polishSoftFleeceCoolerMossCrestMaterials(on: root)
    }

    private static func addBTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleeceCoolerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTRStems(on root: SCNNode) {
        if root.childNode(withName: "htBTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleeceCoolerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleeceCoolerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTRBees(on root: SCNNode) {
        if root.childNode(withName: "htBTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleeceCoolerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTRDew(on root: SCNNode) {
        if root.childNode(withName: "htBTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleeceCoolerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleeceCoolerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleeceCoolerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTRStone(on root: SCNNode) {
        if root.childNode(withName: "htBTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleeceCoolerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleeceCoolerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleeceCoolerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTRBase(on root: SCNNode) {
        if root.childNode(withName: "htBTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleeceCoolerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFleeceCoolerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleeceCoolerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
