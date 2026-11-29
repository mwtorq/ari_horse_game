import SceneKit
import UIKit

/// Soft HT SoftGroomKitTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKUBlooms(on: root)
        addHKUStems(on: root)
        addHKULeaves(on: root)
        addHKUBees(on: root)
        addHKUDew(on: root)
        addHKUGrass(on: root)
        addHKUButterfly(on: root)
        addHKUStone(on: root)
        addHKUSoil(on: root)
        addHKUCloth(on: root)
        addHKUBase(on: root)
        addHKUShadow(on: root)
        polishSoftGroomKitTrayMossCrestMaterials(on: root)
    }

    private static func addHKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKUStems(on root: SCNNode) {
        if root.childNode(withName: "htHKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKUBees(on root: SCNNode) {
        if root.childNode(withName: "htHKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKUDew(on root: SCNNode) {
        if root.childNode(withName: "htHKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKUStone(on root: SCNNode) {
        if root.childNode(withName: "htHKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKUBase(on root: SCNNode) {
        if root.childNode(withName: "htHKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
