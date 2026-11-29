import SceneKit
import UIKit

/// Soft HT SoftStableEyeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableEyeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSABlooms(on: root)
        addGSAStems(on: root)
        addGSALeaves(on: root)
        addGSABees(on: root)
        addGSADew(on: root)
        addGSAGrass(on: root)
        addGSAButterfly(on: root)
        addGSAStone(on: root)
        addGSASoil(on: root)
        addGSACloth(on: root)
        addGSABase(on: root)
        addGSAShadow(on: root)
        polishSoftStableEyeMossCrestMaterials(on: root)
    }

    private static func addGSABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableEyeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSAStems(on root: SCNNode) {
        if root.childNode(withName: "htGSAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableEyeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableEyeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSABees(on root: SCNNode) {
        if root.childNode(withName: "htGSABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableEyeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSADew(on root: SCNNode) {
        if root.childNode(withName: "htGSADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableEyeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableEyeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableEyeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSAStone(on root: SCNNode) {
        if root.childNode(withName: "htGSAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableEyeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSASoil(on root: SCNNode) {
        if root.childNode(withName: "htGSASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableEyeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSACloth(on root: SCNNode) {
        if root.childNode(withName: "htGSACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableEyeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSABase(on root: SCNNode) {
        if root.childNode(withName: "htGSABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableEyeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStableEyeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableEyeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
