import SceneKit
import UIKit

/// Soft HT SoftLungwortCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungwortCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLuoBlooms(on: root)
        addLuoStems(on: root)
        addLuoLeaves(on: root)
        addLuoBees(on: root)
        addLuoDew(on: root)
        addLuoGrass(on: root)
        addLuoButterfly(on: root)
        addLuoStone(on: root)
        addLuoSoil(on: root)
        addLuoCloth(on: root)
        addLuoBase(on: root)
        addLuoShadow(on: root)
        polishSoftLungwortCrestMaterials(on: root)
    }

    private static func addLuoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLuoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungwortCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLuoStems(on root: SCNNode) {
        if root.childNode(withName: "htLuoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungwortCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLuoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLuoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungwortCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLuoBees(on root: SCNNode) {
        if root.childNode(withName: "htLuoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungwortCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLuoDew(on root: SCNNode) {
        if root.childNode(withName: "htLuoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungwortCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLuoGrass(on root: SCNNode) {
        if root.childNode(withName: "htLuoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungwortCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLuoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLuoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungwortCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLuoStone(on root: SCNNode) {
        if root.childNode(withName: "htLuoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungwortCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLuoSoil(on root: SCNNode) {
        if root.childNode(withName: "htLuoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungwortCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLuoCloth(on root: SCNNode) {
        if root.childNode(withName: "htLuoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungwortCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLuoBase(on root: SCNNode) {
        if root.childNode(withName: "htLuoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungwortCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLuoShadow(on root: SCNNode) {
        if root.childNode(withName: "htLuoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLuoShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLungwortCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungwortCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
