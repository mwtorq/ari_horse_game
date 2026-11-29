import SceneKit
import UIKit

/// Soft HT SoftAirHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRUBlooms(on: root)
        addCRUStems(on: root)
        addCRULeaves(on: root)
        addCRUBees(on: root)
        addCRUDew(on: root)
        addCRUGrass(on: root)
        addCRUButterfly(on: root)
        addCRUStone(on: root)
        addCRUSoil(on: root)
        addCRUCloth(on: root)
        addCRUBase(on: root)
        addCRUShadow(on: root)
        polishSoftAirHoseMossCrestMaterials(on: root)
    }

    private static func addCRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRUStems(on root: SCNNode) {
        if root.childNode(withName: "htCRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRUBees(on root: SCNNode) {
        if root.childNode(withName: "htCRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRUDew(on root: SCNNode) {
        if root.childNode(withName: "htCRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRUStone(on root: SCNNode) {
        if root.childNode(withName: "htCRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRUBase(on root: SCNNode) {
        if root.childNode(withName: "htCRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
