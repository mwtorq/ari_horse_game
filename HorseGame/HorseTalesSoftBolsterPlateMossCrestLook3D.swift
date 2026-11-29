import SceneKit
import UIKit

/// Soft HT SoftBolsterPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBolsterPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDUBlooms(on: root)
        addCDUStems(on: root)
        addCDULeaves(on: root)
        addCDUBees(on: root)
        addCDUDew(on: root)
        addCDUGrass(on: root)
        addCDUButterfly(on: root)
        addCDUStone(on: root)
        addCDUSoil(on: root)
        addCDUCloth(on: root)
        addCDUBase(on: root)
        addCDUShadow(on: root)
        polishSoftBolsterPlateMossCrestMaterials(on: root)
    }

    private static func addCDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBolsterPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDUStems(on root: SCNNode) {
        if root.childNode(withName: "htCDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBolsterPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBolsterPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDUBees(on root: SCNNode) {
        if root.childNode(withName: "htCDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBolsterPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDUDew(on root: SCNNode) {
        if root.childNode(withName: "htCDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBolsterPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBolsterPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBolsterPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDUStone(on root: SCNNode) {
        if root.childNode(withName: "htCDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBolsterPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBolsterPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBolsterPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDUBase(on root: SCNNode) {
        if root.childNode(withName: "htCDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBolsterPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBolsterPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBolsterPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
