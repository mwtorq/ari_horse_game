import SceneKit
import UIKit

/// Soft HT SoftBarnLightningRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnLightningRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOABlooms(on: root)
        addGOAStems(on: root)
        addGOALeaves(on: root)
        addGOABees(on: root)
        addGOADew(on: root)
        addGOAGrass(on: root)
        addGOAButterfly(on: root)
        addGOAStone(on: root)
        addGOASoil(on: root)
        addGOACloth(on: root)
        addGOABase(on: root)
        addGOAShadow(on: root)
        polishSoftBarnLightningRodMossCrestMaterials(on: root)
    }

    private static func addGOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnLightningRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOAStems(on root: SCNNode) {
        if root.childNode(withName: "htGOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnLightningRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnLightningRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOABees(on root: SCNNode) {
        if root.childNode(withName: "htGOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnLightningRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOADew(on root: SCNNode) {
        if root.childNode(withName: "htGOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnLightningRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnLightningRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnLightningRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOAStone(on root: SCNNode) {
        if root.childNode(withName: "htGOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnLightningRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOASoil(on root: SCNNode) {
        if root.childNode(withName: "htGOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnLightningRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOACloth(on root: SCNNode) {
        if root.childNode(withName: "htGOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnLightningRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOABase(on root: SCNNode) {
        if root.childNode(withName: "htGOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnLightningRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnLightningRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnLightningRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
