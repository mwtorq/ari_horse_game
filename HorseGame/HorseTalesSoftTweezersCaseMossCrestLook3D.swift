import SceneKit
import UIKit

/// Soft HT SoftTweezersCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTweezersCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZDBlooms(on: root)
        addDZDStems(on: root)
        addDZDLeaves(on: root)
        addDZDBees(on: root)
        addDZDDew(on: root)
        addDZDGrass(on: root)
        addDZDButterfly(on: root)
        addDZDStone(on: root)
        addDZDSoil(on: root)
        addDZDCloth(on: root)
        addDZDBase(on: root)
        addDZDShadow(on: root)
        polishSoftTweezersCaseMossCrestMaterials(on: root)
    }

    private static func addDZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTweezersCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZDStems(on root: SCNNode) {
        if root.childNode(withName: "htDZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTweezersCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTweezersCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZDBees(on root: SCNNode) {
        if root.childNode(withName: "htDZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTweezersCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZDDew(on root: SCNNode) {
        if root.childNode(withName: "htDZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTweezersCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTweezersCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTweezersCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZDStone(on root: SCNNode) {
        if root.childNode(withName: "htDZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTweezersCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTweezersCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTweezersCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZDBase(on root: SCNNode) {
        if root.childNode(withName: "htDZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTweezersCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTweezersCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTweezersCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
