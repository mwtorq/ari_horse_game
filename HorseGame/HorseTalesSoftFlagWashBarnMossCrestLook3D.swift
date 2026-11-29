import SceneKit
import UIKit

/// Soft HT SoftFlagWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXABlooms(on: root)
        addIXAStems(on: root)
        addIXALeaves(on: root)
        addIXABees(on: root)
        addIXADew(on: root)
        addIXAGrass(on: root)
        addIXAButterfly(on: root)
        addIXAStone(on: root)
        addIXASoil(on: root)
        addIXACloth(on: root)
        addIXABase(on: root)
        addIXAShadow(on: root)
        polishSoftFlagWashBarnMossCrestMaterials(on: root)
    }

    private static func addIXABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXAStems(on root: SCNNode) {
        if root.childNode(withName: "htIXAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXABees(on root: SCNNode) {
        if root.childNode(withName: "htIXABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXADew(on root: SCNNode) {
        if root.childNode(withName: "htIXADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXAStone(on root: SCNNode) {
        if root.childNode(withName: "htIXAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXASoil(on root: SCNNode) {
        if root.childNode(withName: "htIXASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXACloth(on root: SCNNode) {
        if root.childNode(withName: "htIXACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXABase(on root: SCNNode) {
        if root.childNode(withName: "htIXABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFlagWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
