import SceneKit
import UIKit

/// Soft HT SoftShoulderGuardRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoulderGuardRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHEBlooms(on: root)
        addFHEStems(on: root)
        addFHELeaves(on: root)
        addFHEBees(on: root)
        addFHEDew(on: root)
        addFHEGrass(on: root)
        addFHEButterfly(on: root)
        addFHEStone(on: root)
        addFHESoil(on: root)
        addFHECloth(on: root)
        addFHEBase(on: root)
        addFHEShadow(on: root)
        polishSoftShoulderGuardRugMossCrestMaterials(on: root)
    }

    private static func addFHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoulderGuardRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHEStems(on root: SCNNode) {
        if root.childNode(withName: "htFHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoulderGuardRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoulderGuardRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHEBees(on root: SCNNode) {
        if root.childNode(withName: "htFHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoulderGuardRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHEDew(on root: SCNNode) {
        if root.childNode(withName: "htFHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoulderGuardRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoulderGuardRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoulderGuardRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHEStone(on root: SCNNode) {
        if root.childNode(withName: "htFHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoulderGuardRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHESoil(on root: SCNNode) {
        if root.childNode(withName: "htFHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHECloth(on root: SCNNode) {
        if root.childNode(withName: "htFHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHEBase(on root: SCNNode) {
        if root.childNode(withName: "htFHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShoulderGuardRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoulderGuardRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
