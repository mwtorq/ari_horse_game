import SceneKit
import UIKit

/// Soft HT SoftDenierRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenierRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHMBlooms(on: root)
        addFHMStems(on: root)
        addFHMLeaves(on: root)
        addFHMBees(on: root)
        addFHMDew(on: root)
        addFHMGrass(on: root)
        addFHMButterfly(on: root)
        addFHMStone(on: root)
        addFHMSoil(on: root)
        addFHMCloth(on: root)
        addFHMBase(on: root)
        addFHMShadow(on: root)
        polishSoftDenierRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenierRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHMStems(on root: SCNNode) {
        if root.childNode(withName: "htFHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenierRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenierRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHMBees(on root: SCNNode) {
        if root.childNode(withName: "htFHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenierRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHMDew(on root: SCNNode) {
        if root.childNode(withName: "htFHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenierRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenierRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenierRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHMStone(on root: SCNNode) {
        if root.childNode(withName: "htFHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenierRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDenierRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDenierRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHMBase(on root: SCNNode) {
        if root.childNode(withName: "htFHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDenierRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDenierRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenierRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
