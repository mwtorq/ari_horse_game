import SceneKit
import UIKit

/// Soft HT SoftDropJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOCBlooms(on: root)
        addFOCStems(on: root)
        addFOCLeaves(on: root)
        addFOCBees(on: root)
        addFOCDew(on: root)
        addFOCGrass(on: root)
        addFOCButterfly(on: root)
        addFOCStone(on: root)
        addFOCSoil(on: root)
        addFOCCloth(on: root)
        addFOCBase(on: root)
        addFOCShadow(on: root)
        polishSoftDropJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOCStems(on root: SCNNode) {
        if root.childNode(withName: "htFOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOCBees(on root: SCNNode) {
        if root.childNode(withName: "htFOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOCDew(on root: SCNNode) {
        if root.childNode(withName: "htFOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOCStone(on root: SCNNode) {
        if root.childNode(withName: "htFOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDropJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDropJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOCBase(on root: SCNNode) {
        if root.childNode(withName: "htFOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDropJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDropJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
