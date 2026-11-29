import SceneKit
import UIKit

/// Soft HT SoftFirepitRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirepitRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQkoBlooms(on: root)
        addQkoStems(on: root)
        addQkoLeaves(on: root)
        addQkoBees(on: root)
        addQkoDew(on: root)
        addQkoGrass(on: root)
        addQkoButterfly(on: root)
        addQkoStone(on: root)
        addQkoSoil(on: root)
        addQkoCloth(on: root)
        addQkoBase(on: root)
        addQkoShadow(on: root)
        polishSoftFirepitRingMossCrestMaterials(on: root)
    }

    private static func addQkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirepitRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkoStems(on root: SCNNode) {
        if root.childNode(withName: "htQkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirepitRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirepitRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQkoBees(on root: SCNNode) {
        if root.childNode(withName: "htQkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirepitRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkoDew(on root: SCNNode) {
        if root.childNode(withName: "htQkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirepitRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htQkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirepitRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirepitRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkoStone(on root: SCNNode) {
        if root.childNode(withName: "htQkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirepitRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htQkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirepitRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htQkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirepitRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkoBase(on root: SCNNode) {
        if root.childNode(withName: "htQkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirepitRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htQkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkoShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFirepitRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirepitRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
