import SceneKit
import UIKit

/// Soft HT SoftHolsteinTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHolsteinTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSDBlooms(on: root)
        addBSDStems(on: root)
        addBSDLeaves(on: root)
        addBSDBees(on: root)
        addBSDDew(on: root)
        addBSDGrass(on: root)
        addBSDButterfly(on: root)
        addBSDStone(on: root)
        addBSDSoil(on: root)
        addBSDCloth(on: root)
        addBSDBase(on: root)
        addBSDShadow(on: root)
        polishSoftHolsteinTumblerMossCrestMaterials(on: root)
    }

    private static func addBSDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHolsteinTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSDStems(on root: SCNNode) {
        if root.childNode(withName: "htBSDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHolsteinTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHolsteinTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSDBees(on root: SCNNode) {
        if root.childNode(withName: "htBSDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHolsteinTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSDDew(on root: SCNNode) {
        if root.childNode(withName: "htBSDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHolsteinTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHolsteinTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHolsteinTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSDStone(on root: SCNNode) {
        if root.childNode(withName: "htBSDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHolsteinTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolsteinTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolsteinTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSDBase(on root: SCNNode) {
        if root.childNode(withName: "htBSDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolsteinTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHolsteinTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHolsteinTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
