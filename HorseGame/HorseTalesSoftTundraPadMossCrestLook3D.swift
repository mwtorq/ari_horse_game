import SceneKit
import UIKit

/// Soft HT SoftTundraPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTundraPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTsxBlooms(on: root)
        addTsxStems(on: root)
        addTsxLeaves(on: root)
        addTsxBees(on: root)
        addTsxDew(on: root)
        addTsxGrass(on: root)
        addTsxButterfly(on: root)
        addTsxStone(on: root)
        addTsxSoil(on: root)
        addTsxCloth(on: root)
        addTsxBase(on: root)
        addTsxShadow(on: root)
        polishSoftTundraPadMossCrestMaterials(on: root)
    }

    private static func addTsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTundraPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsxStems(on root: SCNNode) {
        if root.childNode(withName: "htTsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTundraPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTundraPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTsxBees(on root: SCNNode) {
        if root.childNode(withName: "htTsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTundraPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsxDew(on root: SCNNode) {
        if root.childNode(withName: "htTsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTundraPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htTsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTundraPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTundraPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTsxStone(on root: SCNNode) {
        if root.childNode(withName: "htTsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTundraPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htTsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTundraPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htTsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTundraPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsxBase(on root: SCNNode) {
        if root.childNode(withName: "htTsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTundraPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htTsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTsxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTundraPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTundraPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
