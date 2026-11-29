import SceneKit
import UIKit

/// Soft HT SoftOrangeLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrangeLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOraBlooms(on: root)
        addOraStems(on: root)
        addOraLeaves(on: root)
        addOraBees(on: root)
        addOraDew(on: root)
        addOraGrass(on: root)
        addOraButterfly(on: root)
        addOraStone(on: root)
        addOraSoil(on: root)
        addOraCloth(on: root)
        addOraBase(on: root)
        addOraShadow(on: root)
        polishSoftOrangeLichenCrestMaterials(on: root)
    }

    private static func addOraBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOraBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrangeLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOraStems(on root: SCNNode) {
        if root.childNode(withName: "htOraStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrangeLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOraLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOraLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrangeLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOraBees(on root: SCNNode) {
        if root.childNode(withName: "htOraBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrangeLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOraDew(on root: SCNNode) {
        if root.childNode(withName: "htOraDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrangeLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOraGrass(on root: SCNNode) {
        if root.childNode(withName: "htOraGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrangeLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOraButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOraButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrangeLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOraStone(on root: SCNNode) {
        if root.childNode(withName: "htOraStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrangeLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOraSoil(on root: SCNNode) {
        if root.childNode(withName: "htOraSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangeLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOraCloth(on root: SCNNode) {
        if root.childNode(withName: "htOraCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangeLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOraBase(on root: SCNNode) {
        if root.childNode(withName: "htOraBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangeLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOraShadow(on root: SCNNode) {
        if root.childNode(withName: "htOraShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOraShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOrangeLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrangeLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
