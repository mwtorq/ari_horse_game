import SceneKit
import UIKit

/// Soft HT SoftTrainingSurcingleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrainingSurcingleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXABlooms(on: root)
        addBXAStems(on: root)
        addBXALeaves(on: root)
        addBXABees(on: root)
        addBXADew(on: root)
        addBXAGrass(on: root)
        addBXAButterfly(on: root)
        addBXAStone(on: root)
        addBXASoil(on: root)
        addBXACloth(on: root)
        addBXABase(on: root)
        addBXAShadow(on: root)
        polishSoftTrainingSurcingleMossCrestMaterials(on: root)
    }

    private static func addBXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrainingSurcingleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXAStems(on root: SCNNode) {
        if root.childNode(withName: "htBXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrainingSurcingleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrainingSurcingleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXABees(on root: SCNNode) {
        if root.childNode(withName: "htBXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrainingSurcingleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXADew(on root: SCNNode) {
        if root.childNode(withName: "htBXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrainingSurcingleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrainingSurcingleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrainingSurcingleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXAStone(on root: SCNNode) {
        if root.childNode(withName: "htBXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrainingSurcingleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXASoil(on root: SCNNode) {
        if root.childNode(withName: "htBXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrainingSurcingleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXACloth(on root: SCNNode) {
        if root.childNode(withName: "htBXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrainingSurcingleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXABase(on root: SCNNode) {
        if root.childNode(withName: "htBXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrainingSurcingleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrainingSurcingleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrainingSurcingleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
