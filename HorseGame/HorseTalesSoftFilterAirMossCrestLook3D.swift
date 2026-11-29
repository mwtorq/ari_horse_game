import SceneKit
import UIKit

/// Soft HT SoftFilterAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilterAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELSBlooms(on: root)
        addELSStems(on: root)
        addELSLeaves(on: root)
        addELSBees(on: root)
        addELSDew(on: root)
        addELSGrass(on: root)
        addELSButterfly(on: root)
        addELSStone(on: root)
        addELSSoil(on: root)
        addELSCloth(on: root)
        addELSBase(on: root)
        addELSShadow(on: root)
        polishSoftFilterAirMossCrestMaterials(on: root)
    }

    private static func addELSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilterAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELSStems(on root: SCNNode) {
        if root.childNode(withName: "htELSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilterAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilterAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELSBees(on root: SCNNode) {
        if root.childNode(withName: "htELSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilterAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELSDew(on root: SCNNode) {
        if root.childNode(withName: "htELSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilterAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELSGrass(on root: SCNNode) {
        if root.childNode(withName: "htELSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilterAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilterAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELSStone(on root: SCNNode) {
        if root.childNode(withName: "htELSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilterAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELSSoil(on root: SCNNode) {
        if root.childNode(withName: "htELSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilterAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELSCloth(on root: SCNNode) {
        if root.childNode(withName: "htELSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilterAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELSBase(on root: SCNNode) {
        if root.childNode(withName: "htELSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilterAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELSShadow(on root: SCNNode) {
        if root.childNode(withName: "htELSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFilterAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilterAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
