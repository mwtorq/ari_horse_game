import SceneKit
import UIKit

/// Soft HT SoftPipeGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipeGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWUBlooms(on: root)
        addFWUStems(on: root)
        addFWULeaves(on: root)
        addFWUBees(on: root)
        addFWUDew(on: root)
        addFWUGrass(on: root)
        addFWUButterfly(on: root)
        addFWUStone(on: root)
        addFWUSoil(on: root)
        addFWUCloth(on: root)
        addFWUBase(on: root)
        addFWUShadow(on: root)
        polishSoftPipeGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipeGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWUStems(on root: SCNNode) {
        if root.childNode(withName: "htFWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipeGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipeGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWUBees(on root: SCNNode) {
        if root.childNode(withName: "htFWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipeGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWUDew(on root: SCNNode) {
        if root.childNode(withName: "htFWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipeGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipeGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipeGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWUStone(on root: SCNNode) {
        if root.childNode(withName: "htFWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipeGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipeGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipeGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWUBase(on root: SCNNode) {
        if root.childNode(withName: "htFWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipeGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipeGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipeGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
