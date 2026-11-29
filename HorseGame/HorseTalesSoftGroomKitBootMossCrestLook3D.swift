import SceneKit
import UIKit

/// Soft HT SoftGroomKitBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLABlooms(on: root)
        addHLAStems(on: root)
        addHLALeaves(on: root)
        addHLABees(on: root)
        addHLADew(on: root)
        addHLAGrass(on: root)
        addHLAButterfly(on: root)
        addHLAStone(on: root)
        addHLASoil(on: root)
        addHLACloth(on: root)
        addHLABase(on: root)
        addHLAShadow(on: root)
        polishSoftGroomKitBootMossCrestMaterials(on: root)
    }

    private static func addHLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLAStems(on root: SCNNode) {
        if root.childNode(withName: "htHLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLABees(on root: SCNNode) {
        if root.childNode(withName: "htHLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLADew(on root: SCNNode) {
        if root.childNode(withName: "htHLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLAStone(on root: SCNNode) {
        if root.childNode(withName: "htHLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLASoil(on root: SCNNode) {
        if root.childNode(withName: "htHLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLACloth(on root: SCNNode) {
        if root.childNode(withName: "htHLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLABase(on root: SCNNode) {
        if root.childNode(withName: "htHLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGroomKitBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
