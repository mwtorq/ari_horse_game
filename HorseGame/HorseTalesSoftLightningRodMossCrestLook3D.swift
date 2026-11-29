import SceneKit
import UIKit

/// Soft HT SoftLightningRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLightningRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUqeBlooms(on: root)
        addUqeStems(on: root)
        addUqeLeaves(on: root)
        addUqeBees(on: root)
        addUqeDew(on: root)
        addUqeGrass(on: root)
        addUqeButterfly(on: root)
        addUqeStone(on: root)
        addUqeSoil(on: root)
        addUqeCloth(on: root)
        addUqeBase(on: root)
        addUqeShadow(on: root)
        polishSoftLightningRodMossCrestMaterials(on: root)
    }

    private static func addUqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLightningRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUqeStems(on root: SCNNode) {
        if root.childNode(withName: "htUqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLightningRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLightningRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUqeBees(on root: SCNNode) {
        if root.childNode(withName: "htUqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLightningRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUqeDew(on root: SCNNode) {
        if root.childNode(withName: "htUqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLightningRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htUqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLightningRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLightningRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUqeStone(on root: SCNNode) {
        if root.childNode(withName: "htUqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLightningRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htUqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightningRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htUqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightningRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUqeBase(on root: SCNNode) {
        if root.childNode(withName: "htUqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightningRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htUqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUqeShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightningRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLightningRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
