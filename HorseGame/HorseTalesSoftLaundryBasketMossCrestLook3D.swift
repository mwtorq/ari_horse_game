import SceneKit
import UIKit

/// Soft HT SoftLaundryBasketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaundryBasketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTTBlooms(on: root)
        addDTTStems(on: root)
        addDTTLeaves(on: root)
        addDTTBees(on: root)
        addDTTDew(on: root)
        addDTTGrass(on: root)
        addDTTButterfly(on: root)
        addDTTStone(on: root)
        addDTTSoil(on: root)
        addDTTCloth(on: root)
        addDTTBase(on: root)
        addDTTShadow(on: root)
        polishSoftLaundryBasketMossCrestMaterials(on: root)
    }

    private static func addDTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaundryBasketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTTStems(on root: SCNNode) {
        if root.childNode(withName: "htDTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaundryBasketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaundryBasketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTTBees(on root: SCNNode) {
        if root.childNode(withName: "htDTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaundryBasketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTTDew(on root: SCNNode) {
        if root.childNode(withName: "htDTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaundryBasketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaundryBasketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaundryBasketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTTStone(on root: SCNNode) {
        if root.childNode(withName: "htDTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaundryBasketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryBasketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryBasketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTTBase(on root: SCNNode) {
        if root.childNode(withName: "htDTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryBasketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaundryBasketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaundryBasketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
