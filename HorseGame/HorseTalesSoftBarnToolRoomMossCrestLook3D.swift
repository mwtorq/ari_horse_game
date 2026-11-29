import SceneKit
import UIKit

/// Soft HT SoftBarnToolRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnToolRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPABlooms(on: root)
        addGPAStems(on: root)
        addGPALeaves(on: root)
        addGPABees(on: root)
        addGPADew(on: root)
        addGPAGrass(on: root)
        addGPAButterfly(on: root)
        addGPAStone(on: root)
        addGPASoil(on: root)
        addGPACloth(on: root)
        addGPABase(on: root)
        addGPAShadow(on: root)
        polishSoftBarnToolRoomMossCrestMaterials(on: root)
    }

    private static func addGPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnToolRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPAStems(on root: SCNNode) {
        if root.childNode(withName: "htGPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnToolRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnToolRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPABees(on root: SCNNode) {
        if root.childNode(withName: "htGPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnToolRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPADew(on root: SCNNode) {
        if root.childNode(withName: "htGPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnToolRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnToolRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnToolRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPAStone(on root: SCNNode) {
        if root.childNode(withName: "htGPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnToolRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPASoil(on root: SCNNode) {
        if root.childNode(withName: "htGPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnToolRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPACloth(on root: SCNNode) {
        if root.childNode(withName: "htGPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnToolRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPABase(on root: SCNNode) {
        if root.childNode(withName: "htGPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnToolRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnToolRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnToolRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
