import SceneKit
import UIKit

/// Soft HT SoftButterKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPnaBlooms(on: root)
        addPnaStems(on: root)
        addPnaLeaves(on: root)
        addPnaBees(on: root)
        addPnaDew(on: root)
        addPnaGrass(on: root)
        addPnaButterfly(on: root)
        addPnaStone(on: root)
        addPnaSoil(on: root)
        addPnaCloth(on: root)
        addPnaBase(on: root)
        addPnaShadow(on: root)
        polishSoftButterKnifeMossCrestMaterials(on: root)
    }

    private static func addPnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnaStems(on root: SCNNode) {
        if root.childNode(withName: "htPnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPnaBees(on root: SCNNode) {
        if root.childNode(withName: "htPnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnaDew(on root: SCNNode) {
        if root.childNode(withName: "htPnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htPnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPnaStone(on root: SCNNode) {
        if root.childNode(withName: "htPnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htPnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htPnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnaBase(on root: SCNNode) {
        if root.childNode(withName: "htPnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htPnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPnaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softButterKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
