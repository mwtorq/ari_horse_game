import SceneKit
import UIKit

/// Soft HT SoftXylazineVialBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXylazineVialBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHIBlooms(on: root)
        addGHIStems(on: root)
        addGHILeaves(on: root)
        addGHIBees(on: root)
        addGHIDew(on: root)
        addGHIGrass(on: root)
        addGHIButterfly(on: root)
        addGHIStone(on: root)
        addGHISoil(on: root)
        addGHICloth(on: root)
        addGHIBase(on: root)
        addGHIShadow(on: root)
        polishSoftXylazineVialBarnMossCrestMaterials(on: root)
    }

    private static func addGHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softXylazineVialBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHIStems(on root: SCNNode) {
        if root.childNode(withName: "htGHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softXylazineVialBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softXylazineVialBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHIBees(on root: SCNNode) {
        if root.childNode(withName: "htGHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softXylazineVialBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHIDew(on root: SCNNode) {
        if root.childNode(withName: "htGHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softXylazineVialBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softXylazineVialBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softXylazineVialBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHIStone(on root: SCNNode) {
        if root.childNode(withName: "htGHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softXylazineVialBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHISoil(on root: SCNNode) {
        if root.childNode(withName: "htGHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylazineVialBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHICloth(on root: SCNNode) {
        if root.childNode(withName: "htGHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylazineVialBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHIBase(on root: SCNNode) {
        if root.childNode(withName: "htGHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylazineVialBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylazineVialBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXylazineVialBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
