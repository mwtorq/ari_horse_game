import SceneKit
import UIKit

/// Soft HT SoftPiaffeMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPiaffeMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOUBlooms(on: root)
        addFOUStems(on: root)
        addFOULeaves(on: root)
        addFOUBees(on: root)
        addFOUDew(on: root)
        addFOUGrass(on: root)
        addFOUButterfly(on: root)
        addFOUStone(on: root)
        addFOUSoil(on: root)
        addFOUCloth(on: root)
        addFOUBase(on: root)
        addFOUShadow(on: root)
        polishSoftPiaffeMarkerMossCrestMaterials(on: root)
    }

    private static func addFOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPiaffeMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOUStems(on root: SCNNode) {
        if root.childNode(withName: "htFOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPiaffeMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPiaffeMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOUBees(on root: SCNNode) {
        if root.childNode(withName: "htFOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPiaffeMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOUDew(on root: SCNNode) {
        if root.childNode(withName: "htFOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPiaffeMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPiaffeMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPiaffeMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOUStone(on root: SCNNode) {
        if root.childNode(withName: "htFOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPiaffeMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPiaffeMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPiaffeMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOUBase(on root: SCNNode) {
        if root.childNode(withName: "htFOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPiaffeMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPiaffeMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPiaffeMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
