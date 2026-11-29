import SceneKit
import UIKit

/// Soft HT SoftCampStoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCampStoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRkoBlooms(on: root)
        addRkoStems(on: root)
        addRkoLeaves(on: root)
        addRkoBees(on: root)
        addRkoDew(on: root)
        addRkoGrass(on: root)
        addRkoButterfly(on: root)
        addRkoStone(on: root)
        addRkoSoil(on: root)
        addRkoCloth(on: root)
        addRkoBase(on: root)
        addRkoShadow(on: root)
        polishSoftCampStoolMossCrestMaterials(on: root)
    }

    private static func addRkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCampStoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkoStems(on root: SCNNode) {
        if root.childNode(withName: "htRkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCampStoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCampStoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRkoBees(on root: SCNNode) {
        if root.childNode(withName: "htRkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCampStoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkoDew(on root: SCNNode) {
        if root.childNode(withName: "htRkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCampStoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htRkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCampStoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCampStoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkoStone(on root: SCNNode) {
        if root.childNode(withName: "htRkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCampStoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htRkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCampStoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htRkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCampStoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkoBase(on root: SCNNode) {
        if root.childNode(withName: "htRkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCampStoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htRkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkoShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCampStoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCampStoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
