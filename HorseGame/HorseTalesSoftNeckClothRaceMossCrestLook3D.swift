import SceneKit
import UIKit

/// Soft HT SoftNeckClothRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckClothRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGLABlooms(on: root)
        addGLAStems(on: root)
        addGLALeaves(on: root)
        addGLABees(on: root)
        addGLADew(on: root)
        addGLAGrass(on: root)
        addGLAButterfly(on: root)
        addGLAStone(on: root)
        addGLASoil(on: root)
        addGLACloth(on: root)
        addGLABase(on: root)
        addGLAShadow(on: root)
        polishSoftNeckClothRaceMossCrestMaterials(on: root)
    }

    private static func addGLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckClothRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLAStems(on root: SCNNode) {
        if root.childNode(withName: "htGLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckClothRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckClothRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGLABees(on root: SCNNode) {
        if root.childNode(withName: "htGLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckClothRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLADew(on root: SCNNode) {
        if root.childNode(withName: "htGLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckClothRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckClothRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckClothRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGLAStone(on root: SCNNode) {
        if root.childNode(withName: "htGLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckClothRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGLASoil(on root: SCNNode) {
        if root.childNode(withName: "htGLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeckClothRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLACloth(on root: SCNNode) {
        if root.childNode(withName: "htGLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeckClothRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLABase(on root: SCNNode) {
        if root.childNode(withName: "htGLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeckClothRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGLAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeckClothRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckClothRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
