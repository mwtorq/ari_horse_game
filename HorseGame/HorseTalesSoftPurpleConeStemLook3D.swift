import SceneKit
import UIKit

/// Soft HT SoftPurpleConeStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleConeStemLook3D {

    static func applyAll(on root: SCNNode) {
        addPcsBlooms(on: root)
        addPcsStems(on: root)
        addPcsLeaves(on: root)
        addPcsBees(on: root)
        addPcsDew(on: root)
        addPcsGrass(on: root)
        addPcsButterfly(on: root)
        addPcsStone(on: root)
        addPcsSoil(on: root)
        addPcsCloth(on: root)
        addPcsBase(on: root)
        addPcsShadow(on: root)
        polishSoftPurpleConeStemMaterials(on: root)
    }

    private static func addPcsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPcsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleConeStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcsStems(on root: SCNNode) {
        if root.childNode(withName: "htPcsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleConeStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPcsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleConeStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPcsBees(on root: SCNNode) {
        if root.childNode(withName: "htPcsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleConeStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcsDew(on root: SCNNode) {
        if root.childNode(withName: "htPcsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleConeStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPcsGrass(on root: SCNNode) {
        if root.childNode(withName: "htPcsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleConeStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPcsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPcsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleConeStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPcsStone(on root: SCNNode) {
        if root.childNode(withName: "htPcsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleConeStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPcsSoil(on root: SCNNode) {
        if root.childNode(withName: "htPcsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcsCloth(on root: SCNNode) {
        if root.childNode(withName: "htPcsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcsBase(on root: SCNNode) {
        if root.childNode(withName: "htPcsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPcsShadow(on root: SCNNode) {
        if root.childNode(withName: "htPcsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPcsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPurpleConeStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleConeStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
