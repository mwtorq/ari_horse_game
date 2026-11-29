import SceneKit
import UIKit

/// Soft HT SoftKindlingPileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKindlingPileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTkoBlooms(on: root)
        addTkoStems(on: root)
        addTkoLeaves(on: root)
        addTkoBees(on: root)
        addTkoDew(on: root)
        addTkoGrass(on: root)
        addTkoButterfly(on: root)
        addTkoStone(on: root)
        addTkoSoil(on: root)
        addTkoCloth(on: root)
        addTkoBase(on: root)
        addTkoShadow(on: root)
        polishSoftKindlingPileMossCrestMaterials(on: root)
    }

    private static func addTkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softKindlingPileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkoStems(on root: SCNNode) {
        if root.childNode(withName: "htTkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softKindlingPileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softKindlingPileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkoBees(on root: SCNNode) {
        if root.childNode(withName: "htTkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softKindlingPileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkoDew(on root: SCNNode) {
        if root.childNode(withName: "htTkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softKindlingPileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softKindlingPileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softKindlingPileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkoStone(on root: SCNNode) {
        if root.childNode(withName: "htTkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softKindlingPileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKindlingPileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKindlingPileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkoBase(on root: SCNNode) {
        if root.childNode(withName: "htTkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKindlingPileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkoShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKindlingPileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKindlingPileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
