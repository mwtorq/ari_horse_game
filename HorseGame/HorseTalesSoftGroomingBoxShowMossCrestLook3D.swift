import SceneKit
import UIKit

/// Soft HT SoftGroomingBoxShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomingBoxShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTKBlooms(on: root)
        addFTKStems(on: root)
        addFTKLeaves(on: root)
        addFTKBees(on: root)
        addFTKDew(on: root)
        addFTKGrass(on: root)
        addFTKButterfly(on: root)
        addFTKStone(on: root)
        addFTKSoil(on: root)
        addFTKCloth(on: root)
        addFTKBase(on: root)
        addFTKShadow(on: root)
        polishSoftGroomingBoxShowMossCrestMaterials(on: root)
    }

    private static func addFTKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomingBoxShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTKStems(on root: SCNNode) {
        if root.childNode(withName: "htFTKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomingBoxShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomingBoxShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTKBees(on root: SCNNode) {
        if root.childNode(withName: "htFTKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomingBoxShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTKDew(on root: SCNNode) {
        if root.childNode(withName: "htFTKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomingBoxShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomingBoxShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomingBoxShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTKStone(on root: SCNNode) {
        if root.childNode(withName: "htFTKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomingBoxShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomingBoxShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomingBoxShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTKBase(on root: SCNNode) {
        if root.childNode(withName: "htFTKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomingBoxShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGroomingBoxShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomingBoxShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
