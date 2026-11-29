import SceneKit
import UIKit

/// Soft HT SoftBarnLatchSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnLatchSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOLBlooms(on: root)
        addGOLStems(on: root)
        addGOLLeaves(on: root)
        addGOLBees(on: root)
        addGOLDew(on: root)
        addGOLGrass(on: root)
        addGOLButterfly(on: root)
        addGOLStone(on: root)
        addGOLSoil(on: root)
        addGOLCloth(on: root)
        addGOLBase(on: root)
        addGOLShadow(on: root)
        polishSoftBarnLatchSetMossCrestMaterials(on: root)
    }

    private static func addGOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnLatchSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOLStems(on root: SCNNode) {
        if root.childNode(withName: "htGOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnLatchSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnLatchSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOLBees(on root: SCNNode) {
        if root.childNode(withName: "htGOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnLatchSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOLDew(on root: SCNNode) {
        if root.childNode(withName: "htGOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnLatchSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnLatchSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnLatchSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOLStone(on root: SCNNode) {
        if root.childNode(withName: "htGOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnLatchSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnLatchSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnLatchSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOLBase(on root: SCNNode) {
        if root.childNode(withName: "htGOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnLatchSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnLatchSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnLatchSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
