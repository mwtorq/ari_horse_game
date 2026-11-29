import SceneKit
import UIKit

/// Soft HT SoftPetalPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPetalPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVnaBlooms(on: root)
        addVnaStems(on: root)
        addVnaLeaves(on: root)
        addVnaBees(on: root)
        addVnaDew(on: root)
        addVnaGrass(on: root)
        addVnaButterfly(on: root)
        addVnaStone(on: root)
        addVnaSoil(on: root)
        addVnaCloth(on: root)
        addVnaBase(on: root)
        addVnaShadow(on: root)
        polishSoftPetalPlateMossCrestMaterials(on: root)
    }

    private static func addVnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPetalPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVnaStems(on root: SCNNode) {
        if root.childNode(withName: "htVnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPetalPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPetalPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVnaBees(on root: SCNNode) {
        if root.childNode(withName: "htVnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPetalPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVnaDew(on root: SCNNode) {
        if root.childNode(withName: "htVnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPetalPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htVnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPetalPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPetalPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVnaStone(on root: SCNNode) {
        if root.childNode(withName: "htVnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPetalPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htVnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPetalPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htVnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPetalPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVnaBase(on root: SCNNode) {
        if root.childNode(withName: "htVnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPetalPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htVnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVnaShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPetalPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPetalPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
