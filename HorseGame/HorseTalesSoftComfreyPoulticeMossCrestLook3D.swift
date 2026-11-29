import SceneKit
import UIKit

/// Soft HT SoftComfreyPoulticeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftComfreyPoulticeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDUBlooms(on: root)
        addFDUStems(on: root)
        addFDULeaves(on: root)
        addFDUBees(on: root)
        addFDUDew(on: root)
        addFDUGrass(on: root)
        addFDUButterfly(on: root)
        addFDUStone(on: root)
        addFDUSoil(on: root)
        addFDUCloth(on: root)
        addFDUBase(on: root)
        addFDUShadow(on: root)
        polishSoftComfreyPoulticeMossCrestMaterials(on: root)
    }

    private static func addFDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softComfreyPoulticeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDUStems(on root: SCNNode) {
        if root.childNode(withName: "htFDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softComfreyPoulticeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softComfreyPoulticeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDUBees(on root: SCNNode) {
        if root.childNode(withName: "htFDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softComfreyPoulticeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDUDew(on root: SCNNode) {
        if root.childNode(withName: "htFDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softComfreyPoulticeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softComfreyPoulticeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softComfreyPoulticeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDUStone(on root: SCNNode) {
        if root.childNode(withName: "htFDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softComfreyPoulticeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softComfreyPoulticeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softComfreyPoulticeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDUBase(on root: SCNNode) {
        if root.childNode(withName: "htFDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softComfreyPoulticeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softComfreyPoulticeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftComfreyPoulticeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
