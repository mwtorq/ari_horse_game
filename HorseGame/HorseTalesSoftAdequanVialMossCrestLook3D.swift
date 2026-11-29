import SceneKit
import UIKit

/// Soft HT SoftAdequanVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdequanVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEIBlooms(on: root)
        addFEIStems(on: root)
        addFEILeaves(on: root)
        addFEIBees(on: root)
        addFEIDew(on: root)
        addFEIGrass(on: root)
        addFEIButterfly(on: root)
        addFEIStone(on: root)
        addFEISoil(on: root)
        addFEICloth(on: root)
        addFEIBase(on: root)
        addFEIShadow(on: root)
        polishSoftAdequanVialMossCrestMaterials(on: root)
    }

    private static func addFEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdequanVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEIStems(on root: SCNNode) {
        if root.childNode(withName: "htFEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdequanVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdequanVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEIBees(on root: SCNNode) {
        if root.childNode(withName: "htFEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdequanVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEIDew(on root: SCNNode) {
        if root.childNode(withName: "htFEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdequanVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdequanVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdequanVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEIStone(on root: SCNNode) {
        if root.childNode(withName: "htFEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdequanVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEISoil(on root: SCNNode) {
        if root.childNode(withName: "htFEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdequanVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEICloth(on root: SCNNode) {
        if root.childNode(withName: "htFEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdequanVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEIBase(on root: SCNNode) {
        if root.childNode(withName: "htFEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdequanVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAdequanVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdequanVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
