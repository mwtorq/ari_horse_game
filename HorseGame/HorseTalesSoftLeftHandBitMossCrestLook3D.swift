import SceneKit
import UIKit

/// Soft HT SoftLeftHandBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeftHandBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEUBlooms(on: root)
        addEEUStems(on: root)
        addEEULeaves(on: root)
        addEEUBees(on: root)
        addEEUDew(on: root)
        addEEUGrass(on: root)
        addEEUButterfly(on: root)
        addEEUStone(on: root)
        addEEUSoil(on: root)
        addEEUCloth(on: root)
        addEEUBase(on: root)
        addEEUShadow(on: root)
        polishSoftLeftHandBitMossCrestMaterials(on: root)
    }

    private static func addEEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeftHandBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEUStems(on root: SCNNode) {
        if root.childNode(withName: "htEEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeftHandBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeftHandBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEUBees(on root: SCNNode) {
        if root.childNode(withName: "htEEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeftHandBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEUDew(on root: SCNNode) {
        if root.childNode(withName: "htEEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeftHandBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeftHandBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeftHandBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEUStone(on root: SCNNode) {
        if root.childNode(withName: "htEEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeftHandBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeftHandBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeftHandBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEUBase(on root: SCNNode) {
        if root.childNode(withName: "htEEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeftHandBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLeftHandBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeftHandBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
