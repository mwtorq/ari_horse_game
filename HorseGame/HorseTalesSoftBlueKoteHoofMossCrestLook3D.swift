import SceneKit
import UIKit

/// Soft HT SoftBlueKoteHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueKoteHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDIBlooms(on: root)
        addFDIStems(on: root)
        addFDILeaves(on: root)
        addFDIBees(on: root)
        addFDIDew(on: root)
        addFDIGrass(on: root)
        addFDIButterfly(on: root)
        addFDIStone(on: root)
        addFDISoil(on: root)
        addFDICloth(on: root)
        addFDIBase(on: root)
        addFDIShadow(on: root)
        polishSoftBlueKoteHoofMossCrestMaterials(on: root)
    }

    private static func addFDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueKoteHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDIStems(on root: SCNNode) {
        if root.childNode(withName: "htFDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueKoteHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueKoteHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDIBees(on root: SCNNode) {
        if root.childNode(withName: "htFDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueKoteHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDIDew(on root: SCNNode) {
        if root.childNode(withName: "htFDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueKoteHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueKoteHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueKoteHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDIStone(on root: SCNNode) {
        if root.childNode(withName: "htFDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueKoteHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDISoil(on root: SCNNode) {
        if root.childNode(withName: "htFDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueKoteHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDICloth(on root: SCNNode) {
        if root.childNode(withName: "htFDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueKoteHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDIBase(on root: SCNNode) {
        if root.childNode(withName: "htFDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueKoteHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueKoteHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueKoteHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
