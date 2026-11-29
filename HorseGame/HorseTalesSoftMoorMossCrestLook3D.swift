import SceneKit
import UIKit

/// Soft HT SoftMoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMooBlooms(on: root)
        addMooStems(on: root)
        addMooLeaves(on: root)
        addMooBees(on: root)
        addMooDew(on: root)
        addMooGrass(on: root)
        addMooButterfly(on: root)
        addMooStone(on: root)
        addMooSoil(on: root)
        addMooCloth(on: root)
        addMooBase(on: root)
        addMooShadow(on: root)
        polishSoftMoorMossCrestMaterials(on: root)
    }

    private static func addMooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMooStems(on root: SCNNode) {
        if root.childNode(withName: "htMooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMooBees(on root: SCNNode) {
        if root.childNode(withName: "htMooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMooDew(on root: SCNNode) {
        if root.childNode(withName: "htMooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMooGrass(on root: SCNNode) {
        if root.childNode(withName: "htMooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMooStone(on root: SCNNode) {
        if root.childNode(withName: "htMooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMooSoil(on root: SCNNode) {
        if root.childNode(withName: "htMooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMooCloth(on root: SCNNode) {
        if root.childNode(withName: "htMooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMooBase(on root: SCNNode) {
        if root.childNode(withName: "htMooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMooShadow(on root: SCNNode) {
        if root.childNode(withName: "htMooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMooShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
