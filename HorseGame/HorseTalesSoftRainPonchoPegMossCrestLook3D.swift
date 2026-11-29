import SceneKit
import UIKit

/// Soft HT SoftRainPonchoPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainPonchoPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEAIBlooms(on: root)
        addEAIStems(on: root)
        addEAILeaves(on: root)
        addEAIBees(on: root)
        addEAIDew(on: root)
        addEAIGrass(on: root)
        addEAIButterfly(on: root)
        addEAIStone(on: root)
        addEAISoil(on: root)
        addEAICloth(on: root)
        addEAIBase(on: root)
        addEAIShadow(on: root)
        polishSoftRainPonchoPegMossCrestMaterials(on: root)
    }

    private static func addEAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainPonchoPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAIStems(on root: SCNNode) {
        if root.childNode(withName: "htEAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainPonchoPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainPonchoPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEAIBees(on root: SCNNode) {
        if root.childNode(withName: "htEAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainPonchoPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAIDew(on root: SCNNode) {
        if root.childNode(withName: "htEAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainPonchoPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainPonchoPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainPonchoPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEAIStone(on root: SCNNode) {
        if root.childNode(withName: "htEAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainPonchoPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEAISoil(on root: SCNNode) {
        if root.childNode(withName: "htEAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainPonchoPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAICloth(on root: SCNNode) {
        if root.childNode(withName: "htEAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainPonchoPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAIBase(on root: SCNNode) {
        if root.childNode(withName: "htEAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainPonchoPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEAIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRainPonchoPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainPonchoPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
