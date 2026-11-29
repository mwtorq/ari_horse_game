import SceneKit
import UIKit

/// Soft HT SoftHoeDutchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoeDutchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMIBlooms(on: root)
        addDMIStems(on: root)
        addDMILeaves(on: root)
        addDMIBees(on: root)
        addDMIDew(on: root)
        addDMIGrass(on: root)
        addDMIButterfly(on: root)
        addDMIStone(on: root)
        addDMISoil(on: root)
        addDMICloth(on: root)
        addDMIBase(on: root)
        addDMIShadow(on: root)
        polishSoftHoeDutchMossCrestMaterials(on: root)
    }

    private static func addDMIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoeDutchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMIStems(on root: SCNNode) {
        if root.childNode(withName: "htDMIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoeDutchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoeDutchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMIBees(on root: SCNNode) {
        if root.childNode(withName: "htDMIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoeDutchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMIDew(on root: SCNNode) {
        if root.childNode(withName: "htDMIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoeDutchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoeDutchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoeDutchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMIStone(on root: SCNNode) {
        if root.childNode(withName: "htDMIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoeDutchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMISoil(on root: SCNNode) {
        if root.childNode(withName: "htDMISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoeDutchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMICloth(on root: SCNNode) {
        if root.childNode(withName: "htDMICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoeDutchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMIBase(on root: SCNNode) {
        if root.childNode(withName: "htDMIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoeDutchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoeDutchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoeDutchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
