import SceneKit
import UIKit

/// Soft HT SoftLiverpoolJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiverpoolJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMIBlooms(on: root)
        addFMIStems(on: root)
        addFMILeaves(on: root)
        addFMIBees(on: root)
        addFMIDew(on: root)
        addFMIGrass(on: root)
        addFMIButterfly(on: root)
        addFMIStone(on: root)
        addFMISoil(on: root)
        addFMICloth(on: root)
        addFMIBase(on: root)
        addFMIShadow(on: root)
        polishSoftLiverpoolJumpMossCrestMaterials(on: root)
    }

    private static func addFMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiverpoolJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMIStems(on root: SCNNode) {
        if root.childNode(withName: "htFMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiverpoolJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiverpoolJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMIBees(on root: SCNNode) {
        if root.childNode(withName: "htFMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiverpoolJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMIDew(on root: SCNNode) {
        if root.childNode(withName: "htFMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiverpoolJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiverpoolJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiverpoolJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMIStone(on root: SCNNode) {
        if root.childNode(withName: "htFMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiverpoolJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMISoil(on root: SCNNode) {
        if root.childNode(withName: "htFMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMICloth(on root: SCNNode) {
        if root.childNode(withName: "htFMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMIBase(on root: SCNNode) {
        if root.childNode(withName: "htFMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLiverpoolJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiverpoolJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
