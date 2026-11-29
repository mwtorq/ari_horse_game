import SceneKit
import UIKit

/// Soft HT SoftGroomKitSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKKBlooms(on: root)
        addHKKStems(on: root)
        addHKKLeaves(on: root)
        addHKKBees(on: root)
        addHKKDew(on: root)
        addHKKGrass(on: root)
        addHKKButterfly(on: root)
        addHKKStone(on: root)
        addHKKSoil(on: root)
        addHKKCloth(on: root)
        addHKKBase(on: root)
        addHKKShadow(on: root)
        polishSoftGroomKitSoapMossCrestMaterials(on: root)
    }

    private static func addHKKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKKStems(on root: SCNNode) {
        if root.childNode(withName: "htHKKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKKBees(on root: SCNNode) {
        if root.childNode(withName: "htHKKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKKDew(on root: SCNNode) {
        if root.childNode(withName: "htHKKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKKStone(on root: SCNNode) {
        if root.childNode(withName: "htHKKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKKBase(on root: SCNNode) {
        if root.childNode(withName: "htHKKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGroomKitSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
