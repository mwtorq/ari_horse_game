import SceneKit
import UIKit

/// Soft HT SoftPillarLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPillarLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDoyBlooms(on: root)
        addDoyStems(on: root)
        addDoyLeaves(on: root)
        addDoyBees(on: root)
        addDoyDew(on: root)
        addDoyGrass(on: root)
        addDoyButterfly(on: root)
        addDoyStone(on: root)
        addDoySoil(on: root)
        addDoyCloth(on: root)
        addDoyBase(on: root)
        addDoyShadow(on: root)
        polishSoftPillarLightMossCrestMaterials(on: root)
    }

    private static func addDoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPillarLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoyStems(on root: SCNNode) {
        if root.childNode(withName: "htDoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPillarLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPillarLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDoyBees(on root: SCNNode) {
        if root.childNode(withName: "htDoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPillarLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoyDew(on root: SCNNode) {
        if root.childNode(withName: "htDoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPillarLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htDoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPillarLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPillarLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDoyStone(on root: SCNNode) {
        if root.childNode(withName: "htDoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPillarLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDoySoil(on root: SCNNode) {
        if root.childNode(withName: "htDoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillarLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htDoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillarLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoyBase(on root: SCNNode) {
        if root.childNode(withName: "htDoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillarLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htDoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDoyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPillarLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPillarLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
