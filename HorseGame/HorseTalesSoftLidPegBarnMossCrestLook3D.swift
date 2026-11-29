import SceneKit
import UIKit

/// Soft HT SoftLidPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAIBlooms(on: root)
        addKAIStems(on: root)
        addKAILeaves(on: root)
        addKAIBees(on: root)
        addKAIDew(on: root)
        addKAIGrass(on: root)
        addKAIButterfly(on: root)
        addKAIStone(on: root)
        addKAISoil(on: root)
        addKAICloth(on: root)
        addKAIBase(on: root)
        addKAIShadow(on: root)
        polishSoftLidPegBarnMossCrestMaterials(on: root)
    }

    private static func addKAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAIStems(on root: SCNNode) {
        if root.childNode(withName: "htKAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAIBees(on root: SCNNode) {
        if root.childNode(withName: "htKAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAIDew(on root: SCNNode) {
        if root.childNode(withName: "htKAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAIStone(on root: SCNNode) {
        if root.childNode(withName: "htKAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAISoil(on root: SCNNode) {
        if root.childNode(withName: "htKAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAICloth(on root: SCNNode) {
        if root.childNode(withName: "htKAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAIBase(on root: SCNNode) {
        if root.childNode(withName: "htKAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
