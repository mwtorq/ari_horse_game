import SceneKit
import UIKit

/// Soft HT SoftThuringianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThuringianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSABlooms(on: root)
        addBSAStems(on: root)
        addBSALeaves(on: root)
        addBSABees(on: root)
        addBSADew(on: root)
        addBSAGrass(on: root)
        addBSAButterfly(on: root)
        addBSAStone(on: root)
        addBSASoil(on: root)
        addBSACloth(on: root)
        addBSABase(on: root)
        addBSAShadow(on: root)
        polishSoftThuringianTumblerMossCrestMaterials(on: root)
    }

    private static func addBSABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSABlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThuringianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSAStems(on root: SCNNode) {
        if root.childNode(withName: "htBSAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSAStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThuringianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSALeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThuringianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSABees(on root: SCNNode) {
        if root.childNode(withName: "htBSABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSABees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThuringianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSADew(on root: SCNNode) {
        if root.childNode(withName: "htBSADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSADew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThuringianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSAGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThuringianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSAButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThuringianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSAStone(on root: SCNNode) {
        if root.childNode(withName: "htBSAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSAStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThuringianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSASoil(on root: SCNNode) {
        if root.childNode(withName: "htBSASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSASoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThuringianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSACloth(on root: SCNNode) {
        if root.childNode(withName: "htBSACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSACloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThuringianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSABase(on root: SCNNode) {
        if root.childNode(withName: "htBSABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSABase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThuringianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSAShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThuringianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThuringianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
