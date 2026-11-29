import SceneKit
import UIKit

/// Soft HT SoftGroomKitRaspMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitRaspMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKGBlooms(on: root)
        addHKGStems(on: root)
        addHKGLeaves(on: root)
        addHKGBees(on: root)
        addHKGDew(on: root)
        addHKGGrass(on: root)
        addHKGButterfly(on: root)
        addHKGStone(on: root)
        addHKGSoil(on: root)
        addHKGCloth(on: root)
        addHKGBase(on: root)
        addHKGShadow(on: root)
        polishSoftGroomKitRaspMossCrestMaterials(on: root)
    }

    private static func addHKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitRaspMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKGStems(on root: SCNNode) {
        if root.childNode(withName: "htHKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitRaspMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitRaspMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKGBees(on root: SCNNode) {
        if root.childNode(withName: "htHKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitRaspMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKGDew(on root: SCNNode) {
        if root.childNode(withName: "htHKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitRaspMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitRaspMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitRaspMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKGStone(on root: SCNNode) {
        if root.childNode(withName: "htHKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitRaspMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitRaspMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitRaspMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKGBase(on root: SCNNode) {
        if root.childNode(withName: "htHKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitRaspMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitRaspMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitRaspMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
